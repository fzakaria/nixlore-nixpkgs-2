From: "prtzl" <prtzl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkDerivation version from VERSION file appends a dash (-) to derivation path
Date: Thu, 05 Oct 2023 18:57:19 +0000
Message-ID: <258969.c1749474225@nixpkgs.nixlore.dev>
In-Reply-To: <258969@nixpkgs.nixlore.dev>
References: <258969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258969#issuecomment-1749474225
X-GitHub-Login: prtzl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the info, looks like `lib.fileContents` is just the function I was looking for (interesting that the example matches as well). Therefore the `readFile` works as intended. I will be closing this issue.
