From: "sidkshatriya" <sidkshatriya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `erlang` always wants to update to odbc version
Date: Sun, 26 Sep 2021 18:10:51 +0000
Message-ID: <139473.c927347196@nixpkgs.nixlore.dev>
In-Reply-To: <139473@nixpkgs.nixlore.dev>
References: <139473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139473#issuecomment-927347196
X-GitHub-Login: sidkshatriya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your quick response on this issue! Interestingly there are already pakages in nix that are called `erlang_odbc`, `erlang_odbc_javac` and `erlang_javac`. This is little confusing because `erlang_odbc` has version `24.0.6-odbc` -- here odbc is repeated in the version string.

When you make the fix we would need to ensure that somehow things don't get affected due to this confusing naming scheme in which the variant name is repeated in version string. Is it supposed to be like that?

---
@happysalada Thanks for your appreciative comments about my blog! I'm definitely aware of `helix` and have looked at its website in the past. I have not tried this editor out yet though -- do you like it? It does check lot of my preferences: it is influenced by kakoune, uses rust and the excellent ecosystem of libraries in cargo, has LSP built in and so forth. 

Sadly my editor "exploration budget" is current "spent". I was using (neo)vim & jetbrains clion for rust, then I switched to kakoune as my editor of choice for rust. Shifting to another editor at this stage will be too disruptive. I am reasonably productive in kakoune and do supplement with mainstream IDEs from time to time when needed. I plan to be with kakoune for some more time before I try out another terminal editor. Is helix worth the change from kakoune? Is it mature enough?

Thanks for the suggestion to add rd to nix and appreciate your offer for help. This might be an option in the future but I think I want to hold off for now about that and try to get rd more mature. Unfortunately I have not been able to spend much time on rd lately...

Have a nice day!  Please feel free to email me if you want to talk more about helix. Sounds like you really like it!
