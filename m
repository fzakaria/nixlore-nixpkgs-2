From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runitor: init at 0.9.2
Date: Sat, 30 Apr 2022 18:41:58 +0000
Message-ID: <170566.c1114034891@nixpkgs.nixlore.dev>
In-Reply-To: <170566@nixpkgs.nixlore.dev>
References: <170566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170566#issuecomment-1114034891
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why, yet, but the tests experience a network failure on the ofborg builders... I don't have much time to look into why that is this weekend, so... For the moment, would you mind disabling the tests (or even just those specific tests, if possible...)? Feel free to add a `TODO(cole-h): figure out why tests fail loopback networking in ofborg` comment above it, if you so desire. (FWIW: It builds just fine on my local machine, no networking issues whatsoever.)
