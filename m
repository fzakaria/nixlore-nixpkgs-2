From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 4d-minesweeper: init at 2.0
Date: Sat, 07 Oct 2023 13:10:58 +0000
Message-ID: <244054.c1751709445@nixpkgs.nixlore.dev>
In-Reply-To: <244054@nixpkgs.nixlore.dev>
References: <244054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244054#issuecomment-1751709445
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 244054` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- _4d-minesweeper

Logs: https://termbin.com/9vsi

![image](https://github.com/NixOS/nixpkgs/assets/5861043/60df5c5f-c048-4fef-a32a-c02dd007231b)
```
ERROR: Condition "cache_id.size < 1" is true.
   at: _reload_cache (scene/resources/dynamic_font.cpp:908)

ERROR: Prepare Template: The given export path doesn't exist.
   at: add_message (editor/editor_export.h:254)

ERROR: Project export for preset "Linux/X11" failed.
   at: _fs_changed (editor/editor_node.cpp:818)
```
