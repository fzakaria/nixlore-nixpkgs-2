From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] neovimUtils.makeNeovimConfig: add pathDependencies
Date: Wed, 28 Dec 2022 21:32:49 +0000
Message-ID: <208029.c1366926991@nixpkgs.nixlore.dev>
In-Reply-To: <208029@nixpkgs.nixlore.dev>
References: <208029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208029#issuecomment-1366926991
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this could become confusing very fast, better not rely on PATH too much. Furthermore the nvim-teal-maker seems to work here so why is the change needed ? 
Another issue that could be solved by this MR approach and for which we dont have a solution at the moment is  https://github.com/NixOS/nixpkgs/issues/172538
