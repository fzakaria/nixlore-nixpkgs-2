From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing fails to delete old folders
Date: Fri, 06 Oct 2023 09:28:27 +0000
Message-ID: <259256.c1750277442@nixpkgs.nixlore.dev>
In-Reply-To: <259256@nixpkgs.nixlore.dev>
References: <259256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259256#issuecomment-1750277442
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, the first commit solves the issue with substring ids. the second commit solves the issue with ids like "hello/world". I tried escaping the id to send a DELETE request but couldn't find out how to correctly escape the / in the id
