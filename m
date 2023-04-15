From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-screenaudio: init at 1.8.0
Date: Sat, 15 Apr 2023 23:32:27 +0000
Message-ID: <199379.c1510000476@nixpkgs.nixlore.dev>
In-Reply-To: <199379@nixpkgs.nixlore.dev>
References: <199379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199379#issuecomment-1510000476
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes it is an issue with this package right now. It is for some reason unable to see available sources and devices. You are unable to change your default input and output and the streaming fails with this error. I haven't figured out why yet. Probably a missing dependency.
