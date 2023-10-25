From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chrony: Let Chrony control/track RTC drift
Date: Wed, 25 Oct 2023 09:05:01 +0000
Message-ID: <259405.c1778829898@nixpkgs.nixlore.dev>
In-Reply-To: <259405@nixpkgs.nixlore.dev>
References: <259405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259405#issuecomment-1778829898
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @thoughtpolice, is it possible you look over this and merge it?
This has been working fine for me for months on dozens of systems.

If the system doesn't have an RTC or it can't be controlled, there'll be an error message in the log but chrony continues to function as normal.
