From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.orange3: init at 3.34.0
Date: Wed, 04 Jan 2023 20:01:06 +0000
Message-ID: <208939.c1371360040@nixpkgs.nixlore.dev>
In-Reply-To: <208939@nixpkgs.nixlore.dev>
References: <208939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208939#issuecomment-1371360040
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much, @fabaff and @risicle! :pray:
I feel like I've already learned a lot from your reviews.
I tried fixing the issues according to your feedback and have resolved the comments, that I've dealt with.

**Tests are still not enabled for all added packages**
I've enabled checks/tests for `baycomp` and `serverfiles` without problems.
The checks for `anyqt` and `qasync` fail due to some issues with pyqt5 modules and the tests for `opentsne` seem to require some archive that  I do not know how to pass.
