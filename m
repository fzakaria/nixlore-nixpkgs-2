From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add missing removeAttrs builtin
Date: Thu, 20 Apr 2023 17:52:48 +0000
Message-ID: <227124.c1516724425@nixpkgs.nixlore.dev>
In-Reply-To: <227124@nixpkgs.nixlore.dev>
References: <227124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227124#issuecomment-1516724425
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry; this PR was supposed to be a trivial change that would be merged in. We already agree that `removeAttrs` is what it is. This PR addresses a specific issue; having it in `builtins` and not in `lib` is surprising. Renaming it doesn't solve that issue. I agree that `removeAttrs` is imperfect, but many have learned to use it. If you disagree with that premise, I will just close the PR.

If you want to re-think how the lib is structured, then let's have that conversation. But holistically and in a separate space. For example, if we had per-type prefixes like `lib.attrs`, `lib.lists`, `lib.strings`, ... then it becomes possible to add common nouns to these namespaces like `find`, `id`, `map` that makes sense with each respective types. We could also look at what Haskell and Idris are doing and draw inspiration from there.
