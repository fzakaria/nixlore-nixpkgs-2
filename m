From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: allow changing logType
Date: Fri, 28 Oct 2022 11:12:03 +0000
Message-ID: <198142.c1294867453@nixpkgs.nixlore.dev>
In-Reply-To: <198142@nixpkgs.nixlore.dev>
References: <198142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198142#issuecomment-1294867453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The log app is only working with log_type file and the log format for syslog and systemd is in json which makes it unnecessarily hard to understand when viewing with journalctl.
