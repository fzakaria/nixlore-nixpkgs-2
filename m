From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add Tesseract 5 & update Tessdata to 4.1.0
Date: Sun, 01 May 2022 13:35:57 +0000
Message-ID: <170653.c1114240811@nixpkgs.nixlore.dev>
In-Reply-To: <170653@nixpkgs.nixlore.dev>
References: <170653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170653#issuecomment-1114240811
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I add myself as a maintainer for `tesseract5`?

If you are interested in this package then it probably makes sense. cc @viric @erikarvstedt if they want to still maintain Tesseract 5. 

> Should this be noted in the release notes?

Not necessary. It is not a BC break or significant package.

-----

Would also be nice if you could follow the contribution guidelines for commit messages – you should have two commits:

- tesseract4.tessdata: 4.0.0 → 4.1.0
- tesseract5: init at 5.1.0

----

Changelogs look okay:

- https://github.com/tesseract-ocr/tessdata/releases/tag/4.1.0
- https://github.com/tesseract-ocr/tesseract/releases
  - There are many CMake improvements but according to [5.0.1](https://github.com/tesseract-ocr/tesseract/releases/tag/5.0.1), distros should stay with autotools (for now).
  - We might want to add libarchive & libcurl dependencies.
