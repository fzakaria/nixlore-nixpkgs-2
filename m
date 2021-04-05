From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Add option to make certificates world readable
Date: Mon, 05 Apr 2021 09:15:59 +0000
Message-ID: <118428.c813295123@nixpkgs.nixlore.dev>
In-Reply-To: <118428@nixpkgs.nixlore.dev>
References: <118428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118428#issuecomment-813295123
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nobody should use this. We should encourage service module authors to add options for acme instead. That way, you won't have to deal with configuring file paths either.

Adding a service user to a group isn't a hard problem, so we shouldn't accept this as a workaround.
