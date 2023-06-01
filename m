From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-credential-oauth: init at 0.7.0
Date: Thu, 01 Jun 2023 23:00:35 +0000
Message-ID: <235464.r1456419364@nixpkgs.nixlore.dev>
In-Reply-To: <235464@nixpkgs.nixlore.dev>
References: <235464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235464#pullrequestreview-1456419364
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi! Thanks!

Just a suggestion regarding version reporting (something that's hidden by default [?]) and a nit regarding `with lib;` in `meta`.

Feel free to just dismiss the latter. It's more of a fyi, if that makes sense, since you seem to be doing a lot of nixpkgs :)

If you feel fancy, you could also add a very basic `testVersion` test (https://nixos.org/manual/nixpkgs/unstable/#tester-testVersion)

Though be aware this may break in the future (e.g. if the command changes) and if it does, @r-ryantm won't raise an automatic PR for you :^)
