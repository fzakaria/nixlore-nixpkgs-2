From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sysctl: dynamic inotify watches or higher defaults
Date: Wed, 23 Jun 2021 13:46:15 +0000
Message-ID: <126777.c866850126@nixpkgs.nixlore.dev>
In-Reply-To: <126777@nixpkgs.nixlore.dev>
References: <126777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126777#issuecomment-866850126
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don‘t understand the `max_user_instances` default.

I guess it makes sense for `max_user_watches`. The commit explains that the default value changes with 5.11 so we set that same value for everything below 5.11. Seems reasonable.

For `max_user_instances` we only change the default for everything above 5.12, if I understand `kernelAtLeast` correctly. Why is that?

It might be just right, but it looks like different cases. So describing them both with "Dynamic since X" confuses me. Can you maybe elaborate that?
