From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6Packages.qtools - binaries are in .dev output
Date: Thu, 24 Nov 2022 02:33:00 +0000
Message-ID: <202622.c1325870830@nixpkgs.nixlore.dev>
In-Reply-To: <202622@nixpkgs.nixlore.dev>
References: <202622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202622#issuecomment-1325870830
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that these two kind of tools are declared in cmake as `qt_internal_add_app` or `qt_internal_add_tool`, there must be a way to programmatically separate them.
