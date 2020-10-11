From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todosrht: 0.61.11 -> 0.62.1
Date: Sun, 11 Oct 2020 21:51:51 +0000
Message-ID: <100248.c706773159@nixpkgs.nixlore.dev>
In-Reply-To: <100248@nixpkgs.nixlore.dev>
References: <100248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100248#issuecomment-706773159
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then it could be easier to review it all went into 1 PR :). And there is no update script:
> 
> ```
> grep updateScript -R pkgs/applications/version-management/sourcehut/
> ```

Well, I asked if I could bundle all those in one PR and didn't get any answer on IRC, so in doubt, I splitted them :D…
+1 at what @eadwu says regarding `buildGoModule` and required manual intervention to capture the hashes.
