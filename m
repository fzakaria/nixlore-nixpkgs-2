From: "Parasrah" <Parasrah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go-task do not creates expected `task` executable
Date: Wed, 17 Mar 2021 14:53:53 +0000
Message-ID: <116555.c801149578@nixpkgs.nixlore.dev>
In-Reply-To: <116555@nixpkgs.nixlore.dev>
References: <116555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116555#issuecomment-801149578
X-GitHub-Login: Parasrah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change was intentional as otherwise it would conflict with the `task-warrior` binary, and was a requested change on my original PR prior to it being approved. I agree it is inconvenient, and I myself include `go-task` as an overlay in my projects to preserve the original binary name
