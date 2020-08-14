From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueberry: init at 1.3.9
Date: Fri, 14 Aug 2020 13:32:07 +0000
Message-ID: <94819.c674076426@nixpkgs.nixlore.dev>
In-Reply-To: <94819@nixpkgs.nixlore.dev>
References: <94819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94819#issuecomment-674076426
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have replaced `sed` by `substituteInPlace`, but I had to stop using `find` and be explicitly about which files should be edited.
