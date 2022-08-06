From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] listmonk: init at 2.2.0
Date: Sat, 06 Aug 2022 17:58:52 +0000
Message-ID: <185320.rc939556636@nixpkgs.nixlore.dev>
In-Reply-To: <185320.rc939554572@nixpkgs.nixlore.dev>
References: <185320@nixpkgs.nixlore.dev> <185320.rc939554572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185320#discussion_r939556636
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/listmonk/vendor-hash.nix b/pkgs/servers/mail/listmonk/vendor-hash.nix
> @@ -0,0 +1 @@
> +"sha256-qeBuDM3REUxgu3ty02d7qsULH04USE0JUvBrtVnW8vg="

I inspired myself from MailHog, which uses the same mechanism. But I can refactor this into their own files, it was just easier to share them with the `frontend.nix` file sometimes.
