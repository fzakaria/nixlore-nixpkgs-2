From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: re-expose LD_LIBRARY_PATH
Date: Fri, 04 Mar 2022 23:34:08 +0000
Message-ID: <162827.r900809104@nixpkgs.nixlore.dev>
In-Reply-To: <162827@nixpkgs.nixlore.dev>
References: <162827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162827#pullrequestreview-900809104
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's actually the LD_LIBRARY_PATH you're exposing again, not the STEAM_LD_LIBRARY_PATH. That was already exposed with your last patch.

This does not fix my issue, see https://github.com/NixOS/nixpkgs/pull/162828 for that.
