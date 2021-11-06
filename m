From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/google-compute-config: fix module
Date: Sat, 06 Nov 2021 11:58:38 +0000
Message-ID: <144761.rc744117294@nixpkgs.nixlore.dev>
In-Reply-To: <144761.patch.2128f173641a@nixpkgs.nixlore.dev>
References: <144761@nixpkgs.nixlore.dev> <144761.patch.2128f173641a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144761#discussion_r744117294
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/google-compute-guest-agent/0001-oslogin-add-disable-toggle-in-conf-file.patch b/pkgs/tools/virtualization/google-compute-guest-agent/0001-oslogin-add-disable-toggle-in-conf-file.patch
> @@ -0,0 +1,40 @@
> [...]
> +diff --git a/google_guest_agent/oslogin.go b/google_guest_agent/oslogin.go
> +index d05f733..d8a5151 100644
> +--- a/google_guest_agent/oslogin.go
> ++++ b/google_guest_agent/oslogin.go
> +@@ -76,7 +76,8 @@ func (o *osloginMgr) timeout() bool {
> + }
> +
> + func (o *osloginMgr) disabled(os string) bool {

As explained above, needs to have a comment on why we disable this.
