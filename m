From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-ews: fix missing schemas
Date: Tue, 13 Sep 2022 18:42:14 +0000
Message-ID: <190960.rc969971619@nixpkgs.nixlore.dev>
In-Reply-To: <190960.rc968966804@nixpkgs.nixlore.dev>
References: <190960@nixpkgs.nixlore.dev> <190960.rc968966804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190960#discussion_r969971619
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/evolution/evolution-ews/hardcode-gsettings.cocci b/pkgs/applications/networking/mailreaders/evolution/evolution-ews/hardcode-gsettings.cocci
> @@ -0,0 +1,17 @@
> +@@

That’s precisely the point, the patch will fail to generate if we omit a necessary schema from the whitelist.
