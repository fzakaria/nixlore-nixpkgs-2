From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claws-mail{,-gtk3}: 3.17.7->3.17.8 and refactoring
Date: Fri, 27 Nov 2020 09:01:02 +0000
Message-ID: <100143.rc531464960@nixpkgs.nixlore.dev>
In-Reply-To: <100143.rc508685988@nixpkgs.nixlore.dev>
References: <100143@nixpkgs.nixlore.dev> <100143.rc508685988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100143#discussion_r531464960
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/claws-mail/default.nix b/pkgs/applications/networking/mailreaders/claws-mail/default.nix
> @@ -1,104 +1,187 @@
> [...]
> +      [ enablePluginPgp "pgpmime-plugin" ]
> +      [ enablePluginPgp "pgpinline-plugin" ]
> +      [ enablePluginRssyl "rssyl-plugin" ]
> +      [ enablePluginSmime "smime-plugin" ]
> +      [ enablePluginSpamassassin "spamassassin-plugin" ]
> +      [ enablePluginSpamReport "spam_report-plugin" ]
> +      [ enablePluginTnefParse "tnef_parse-plugin" ]
> +      [ enablePluginVcalendar "vcalendar-plugin" ]

@oxzi Are you still planning to do this?
