From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Wed, 22 Sep 2021 17:02:09 +0000
Message-ID: <133537.c925113884@nixpkgs.nixlore.dev>
In-Reply-To: <133537@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#issuecomment-925113884
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another update of the pull request's branch as I just realized https://github.com/OpenPrinting/foomatic-db received some commits in August and September.
They added xml/ppd files for five Ricoh printers:  https://github.com/OpenPrinting/foomatic-db/commit/13e1f23b4dae7987921b89a07fd5ddb0ae5c7a51#diff-91c5b46dc84a94604a4e4d0caed9bf85590a2eddbb12d2e8dc80badf324a9dfb
All packages in the pull request at hand still build fine with the update.  The new ppd files do not contain any new commands that would require an update of the list of commands to be patched.
