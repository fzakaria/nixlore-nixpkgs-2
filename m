From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mlterm: 3.9.1 -> 3.9.2
Date: Mon, 17 Jan 2022 17:48:14 +0000
Message-ID: <155239.c1014775861@nixpkgs.nixlore.dev>
In-Reply-To: <155239@nixpkgs.nixlore.dev>
References: <155239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155239#issuecomment-1014775861
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly, I am not sure why `octavePackages.miscellaneous` depends on mlterm any more.
I just manually ran the test suite for miscellaneous with mlterm removed, and everything passed. I think it may be a left over dependency from when I was putting the definitions together and I forgot to remove this one when merging into master.

Based on the lack of change in test results, I think it is safe to remove mlterm as a `buildInput` for miscellaneous.
