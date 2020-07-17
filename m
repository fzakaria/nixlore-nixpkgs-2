From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 89: electron-5.0.13: 1 advisory [6.8]
Date: Fri, 17 Jul 2020 14:35:38 +0000
Message-ID: <93257.c660141633@nixpkgs.nixlore.dev>
In-Reply-To: <93257@nixpkgs.nixlore.dev>
References: <93257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93257#issuecomment-660141633
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have currently Electron 3, 4, 5, 6, 7, 8, and 9 in master. The default is still Electron 4. AFAICS Electron 3, 4, and 5 are not supported anymore upstream. In my opinion the default should be set to a supported version and Electron <= 5 should be marked as insecure in master.
