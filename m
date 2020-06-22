From: "nshalman" <nshalman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaylink: 5.2.14 -> 5.3.1
Date: Mon, 22 Jun 2020 13:41:20 +0000
Message-ID: <91129.c647526951@nixpkgs.nixlore.dev>
In-Reply-To: <91129@nixpkgs.nixlore.dev>
References: <91129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91129#issuecomment-647526951
X-GitHub-Login: nshalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My test setup for this hardware is currently down. I'll try to carve out some time to turn it back on again and provide feedback.
In the meantime, you should be able to test it locally like so:
```
nixos-rebuild -I nixpkgs=/path/to/your/local/nixpkgs/tree switch 
```
