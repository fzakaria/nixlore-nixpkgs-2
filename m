From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashrom: Install udev-rules file
Date: Tue, 29 Jun 2021 05:07:53 +0000
Message-ID: <128205.c870239403@nixpkgs.nixlore.dev>
In-Reply-To: <128205@nixpkgs.nixlore.dev>
References: <128205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128205#issuecomment-870239403
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We don't have a system-wide plugdev group by default, and I don't believe it makes sense to bulk insert devices into such a group.

@mweinelt Not sure if it really makes sense to use a seperate group for programmer devices, since people who connect a programmer to their computer are most likely the owner of it and using a programmer doesn't have any side-effects to the system they are connected to (which is different for internal programming, but this isn't covered by udev rules anyway).

However, I don't care that much. I applied your suggestions and we can still change it later if we feel this is too overkill.
