From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Selenium `'geckodriver' executable needs to be in PATH.` while packaging a Python script
Date: Thu, 26 Aug 2021 05:42:25 +0000
Message-ID: <133541.c906111325@nixpkgs.nixlore.dev>
In-Reply-To: <133541@nixpkgs.nixlore.dev>
References: <133541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133541#issuecomment-906111325
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something pulls in selenium and it needs geckodriver in PATH. Try adding geckodriver to build inputs?
