From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Authelia
Date: Mon, 09 Jan 2023 11:36:57 +0000
Message-ID: <165345.c1375496841@nixpkgs.nixlore.dev>
In-Reply-To: <165345@nixpkgs.nixlore.dev>
References: <165345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165345#issuecomment-1375496841
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had missed this issue and the linked PRs - and started working on https://github.com/NixOS/nixpkgs/pull/207931. Since authelia uses `pnpm` as the frontend package manager it has a generated package-lock.json which we may or may not want to check into source control. Feel free to close that one if someone has a better solution.
