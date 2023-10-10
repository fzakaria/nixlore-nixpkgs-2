From: "meskill" <meskill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.vadimcn.vscode-lldb: remove custom lldb
Date: Tue, 10 Oct 2023 08:59:03 +0000
Message-ID: <246652.c1754761011@nixpkgs.nixlore.dev>
In-Reply-To: <246652@nixpkgs.nixlore.dev>
References: <246652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246652#issuecomment-1754761011
X-GitHub-Login: meskill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to build this version and this is definitely more restricted version related to Rust features than custom lldb.

I found out this after reading [the discussion](https://github.com/vadimcn/codelldb/discussions/699) and you can find the examples below

Gifs with demonstration
Here as it works before:
![Before](https://github.com/NixOS/nixpkgs/assets/8974488/42b11691-466b-4d3d-b486-5339b659df8b)

and after removing custom lldb:
![After](https://github.com/NixOS/nixpkgs/assets/8974488/380c91ec-3c03-4ea6-a3ad-6ad748e4a84f)
