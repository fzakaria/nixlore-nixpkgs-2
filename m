From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Reduce the closure size of various qt6 packages
Date: Sat, 31 Dec 2022 11:34:13 +0000
Message-ID: <208440.c1368203943@nixpkgs.nixlore.dev>
In-Reply-To: <208440@nixpkgs.nixlore.dev>
References: <208440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208440#issuecomment-1368203943
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

     qt6.qtbase: patch QTEST_ASSERT and other macros to remove reference to qtbase.dev

->

    qt6.qtbase: remove reference to qtbase.dev

    Achieved by patchig QTEST_ASSERT and other macros. This is safe because ... alternatives are ... but ...
