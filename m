From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Thu, 08 Jan 2026 19:47:40 +0000
Message-ID: <216245.c3725483379@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-3725483379
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa 

EDIT: My bad, I just saw that the executable bit issue may have been fixed, I'm trying to rerun again the GUI and will leave a comment with the result

So far, to sum up what is making this PR stuck, it looks like the modules and packages `linux-enable-ir-emitter` and `howdy` are working properly for authentication.

Running the `howdy` GUI `howdy-gtk` is not working due to some issues you have described above in more details : https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-3625982977
