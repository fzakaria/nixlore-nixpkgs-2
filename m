From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/thelounge: add ensureUsers option
Date: Sat, 29 Jan 2022 18:23:49 +0000
Message-ID: <156796.c1024962343@nixpkgs.nixlore.dev>
In-Reply-To: <156796@nixpkgs.nixlore.dev>
References: <156796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156796#issuecomment-1024962343
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If a system doesn't match its configuration then how much value does nixos really offer?

I agree, but my main reason for not making the password change is that it can be edited from the application itself. So, this was the compromise I came to.

Note that this is also how the users/groups module works with options like `users.users.<name>.initialHashedPassword`. I could follow its lead and create two options, one that makes the password match what is in the option no matter one, and one that only sets it upon creation.

If you have any other ideas on how this could be handled, please let me know.
