From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make pkgsStatic set "static" argument to true
Date: Wed, 26 Aug 2020 13:06:55 +0000
Message-ID: <96223.c680867225@nixpkgs.nixlore.dev>
In-Reply-To: <96223@nixpkgs.nixlore.dev>
References: <96223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96223#issuecomment-680867225
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, for *me*... static isn't all-or-nothing and the flag mainly means whether the output for that package will contain `*.so` or `*.a`.  In practice, I believe libc is the last part that you want to make static (in the sense that you want it static usually only when you make all other libraries static a swell).  Still, I do expect most of "static" use cases will be fully static builds, i.e. those you apparently have in mind.
