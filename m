From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-lock-handler: init with corresponding package at 2.4.2
Date: Mon, 09 Oct 2023 16:45:46 +0000
Message-ID: <259196.rc1350546275@nixpkgs.nixlore.dev>
In-Reply-To: <259196@nixpkgs.nixlore.dev>
References: <259196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259196#discussion_r1350546275
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -62,6 +62,8 @@
>  
>  - [stalwart-mail](https://stalw.art), an all-in-one email server (SMTP, IMAP, JMAP). Available as [services.stalwart-mail](#opt-services.stalwart-mail.enable).
>  
> +- [systemd-lock-handler](https://git.sr.ht/~whynothugo/systemd-lock-handler/), a bridge between logind D-Bus events and systemd targets.

Please include a link to the relevant NixOS options:

```
Available as [services.systemd-lock-handler.enable](#opt-services.systemd-lock-handler.enable).
```
