From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalanchego: init at 1.9.7
Date: Fri, 06 Jan 2023 14:31:09 +0000
Message-ID: <208376.c1373713305@nixpkgs.nixlore.dev>
In-Reply-To: <208376@nixpkgs.nixlore.dev>
References: <208376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208376#issuecomment-1373713305
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can we patch things manually to correct it in the meantime?

Yes we can patch the zondax/hid dependency manually on darwin. See the review changes. If you apply all of them, then it will build both on darwin and linux.
