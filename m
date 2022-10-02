From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Launch GameScope/Steam session from Display Manager
Date: Sun, 02 Oct 2022 20:47:33 +0000
Message-ID: <187507.c1264729982@nixpkgs.nixlore.dev>
In-Reply-To: <187507@nixpkgs.nixlore.dev>
References: <187507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187507#issuecomment-1264729982
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @IvarWithoutBones, I had some time to finally address some of the things in the review. Hopefully we can merge soon. Also, I added the same args and env options available on programs.gamescope to steam.gamescopeSession so that one can set vars and args for the session that they don't necessarily want for gamescope launched elsewhere.

Sounds very useful, thanks! I just have one very minor comment, other than that this looks good 👍 

I haven't yet tested this, will do so in a few days.

> Not sure if it is worth all the trouble or not to capture all the possible configurations.

Agreed, documenting how the user can do this themselves (as done in this PR) is more maintainable than covering all edge cases ourselves.
