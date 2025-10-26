From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh plugins: use omz-compatible paths
Date: Sun, 26 Oct 2025 10:56:51 +0000
Message-ID: <101007.c3448418143@nixpkgs.nixlore.dev>
In-Reply-To: <101007@nixpkgs.nixlore.dev>
References: <101007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101007#issuecomment-3448418143
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 101007`
Commit: [`2da1b3de4bf82ad8db6f807ad9d0e9bccfabb05b`](https://github.com/NixOS/nixpkgs/commit/2da1b3de4bf82ad8db6f807ad9d0e9bccfabb05b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2da1b3de4bf82ad8db6f807ad9d0e9bccfabb05b..pull/101007/head))
Merge: [`82896b20c3d7a78fe1947f93bd5f8778c327af2c`](https://github.com/NixOS/nixpkgs/commit/82896b20c3d7a78fe1947f93bd5f8778c327af2c)

Logs: https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/18816915378

---
### `x86_64-linux`

  :x: 1 package failed to build:

- zsh-bd

  :white_check_mark: 6 packages built:

- zsh-autosuggestions
- zsh-fast-syntax-highlighting
- zsh-history-substring-search
- zsh-nix-shell
- zsh-powerlevel10k
- zsh-powerlevel9k

---

Error logs: `x86_64-linux`

zsh-bd
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/cvhiw4ga6jzyyj89ck0ldwkcfvjn39pl-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
ln: failed to create symbolic link &#x27;/nix/store/z9lwcm50qky942pdfvrvbbhjv4sfsghw-zsh-bd-2018-07-04/share/plugins/zsh-db/bd.plugin.zsh&#x27;: No such file or directory</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- zsh-bd

  :white_check_mark: 6 packages built:

- zsh-autosuggestions
- zsh-fast-syntax-highlighting
- zsh-history-substring-search
- zsh-nix-shell
- zsh-powerlevel10k
- zsh-powerlevel9k

---

Error logs: `aarch64-linux`

zsh-bd
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/cvhiw4ga6jzyyj89ck0ldwkcfvjn39pl-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
ln: failed to create symbolic link &#x27;/nix/store/l7vc4npn1fydc3n9fvi5w85639zkjs4s-zsh-bd-2018-07-04/share/plugins/zsh-db/bd.plugin.zsh&#x27;: No such file or directory</pre>
