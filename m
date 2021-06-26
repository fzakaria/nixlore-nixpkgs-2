From: "Ruin0x11" <Ruin0x11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: duplicity: Setting B2 credentials in `targetUrl` property without logging them to systemd
Date: Sat, 26 Jun 2021 18:41:08 +0000
Message-ID: <127844.c869045140@nixpkgs.nixlore.dev>
In-Reply-To: <127844@nixpkgs.nixlore.dev>
References: <127844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127844#issuecomment-869045140
X-GitHub-Login: Ruin0x11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right actually, sorry. For reference I used to have a script I would run via sudo that was unreadable by regular users, to prevent the credentials from being exposed. I will say that's a pretty terrible name, though...

But I'm not sure if the others should be public. They basically amount to your API client ID and the internal name of the storage bucket you choose. I would prefer not to have those exposed, but there's probably not much harm in doing so.
