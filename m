From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNpmPackage: tries to install axios but it's not in the npmDeps causing `ENOTCACHED`
Date: Sun, 10 Sep 2023 14:01:22 +0000
Message-ID: <253879.c1712822667@nixpkgs.nixlore.dev>
In-Reply-To: <253879@nixpkgs.nixlore.dev>
References: <253879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253879#issuecomment-1712822667
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu, I'm having trouble reproducing this myself with a freshly generated lockfile. Can you share your lockfile?

(Also just in case, you do have to make sure to delete the existing `package-lock.json` as well as all `node_modules` directories before `npm` will finally produce a proper lockfile again. Npm upstream has no interest in fixing that keep-broken-lockfiles-broken-at-all-costs behavior because they do not care about reproducibility I guess 🙃)
