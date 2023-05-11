From: "matrss" <matrss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getoptions: fix build
Date: Thu, 11 May 2023 18:57:00 +0000
Message-ID: <231318.c1544522948@nixpkgs.nixlore.dev>
In-Reply-To: <231318@nixpkgs.nixlore.dev>
References: <231318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231318#issuecomment-1544522948
X-GitHub-Login: matrss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

True. My concern is that there might be another similar change to shellcheck in the future that breaks it again, without actually indicating a real problem with the derivation. Since if the static analysis really found a bug without changing the derivation source it is most likely a regression in the used shell, and the functional tests should ideally catch that. Let's wait for Sandro's opinion, I cannot merge anyway.
