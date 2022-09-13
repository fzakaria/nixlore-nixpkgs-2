From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-ews: fix missing schemas
Date: Tue, 13 Sep 2022 17:36:06 +0000
Message-ID: <190960.rc969909178@nixpkgs.nixlore.dev>
In-Reply-To: <190960.rc968966804@nixpkgs.nixlore.dev>
References: <190960@nixpkgs.nixlore.dev> <190960.rc968966804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190960#discussion_r969909178
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/evolution/evolution-ews/hardcode-gsettings.cocci b/pkgs/applications/networking/mailreaders/evolution/evolution-ews/hardcode-gsettings.cocci
> @@ -0,0 +1,17 @@
> +@@

what is the benefit of whitelisting schemas?  It already took months to notice we were missing schema-related patches, if new schemas are introduced upstream we will almost surely miss them.
