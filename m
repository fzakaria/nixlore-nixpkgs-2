From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] buildDotnetModule: `--output` derpecated for building solutions
Date: Tue, 14 Mar 2023 10:15:43 +0000
Message-ID: <221002.c1467805366@nixpkgs.nixlore.dev>
In-Reply-To: <221002@nixpkgs.nixlore.dev>
References: <221002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221002#issuecomment-1467805366
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replacing `--output` with `-p:PublishDir` will silence the warning, but it will not resolve the issue that the warning is warning you against:

> warning NETSDK1194: The "--output" option isn't supported when building a solution. Specifying a solution-level output path results in all projects copying outputs to the same directory, *which can lead to inconsistent builds.*

The situation explained in the warning is still relevant.
