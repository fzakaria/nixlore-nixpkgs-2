From: "brano543" <brano543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] win-dll-links: also copy dll from dependencies
Date: Thu, 31 Aug 2023 12:26:52 +0000
Message-ID: <252459.c1700941133@nixpkgs.nixlore.dev>
In-Reply-To: <252459@nixpkgs.nixlore.dev>
References: <252459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252459#issuecomment-1700941133
X-GitHub-Login: brano543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I have tested the changes and DLLs get copied to output directory. I have also tested to run with wine64 and executable can run being able to find all dependencies.
