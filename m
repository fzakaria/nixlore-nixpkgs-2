From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.acme: Only chmod/chown certificate files when changed.
Date: Sat, 15 Aug 2020 13:55:11 +0000
Message-ID: <95498.c674399102@nixpkgs.nixlore.dev>
In-Reply-To: <95498@nixpkgs.nixlore.dev>
References: <95498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95498#issuecomment-674399102
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reflecting on these changes, it might be nice to have a way to disable this behavior entirely to not trigger postRun and file watchers unnecessarily. Alternatively, chowning/chmoding more freely could be a feature of this module. I don't see why a user that uses the cert needs to be the one that generates the cert.
