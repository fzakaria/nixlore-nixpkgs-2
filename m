From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapBintoolsWith: support LINK.EXE-style args in purity checks
Date: Sat, 29 Apr 2023 14:57:45 +0000
Message-ID: <228820.c1528806785@nixpkgs.nixlore.dev>
In-Reply-To: <228820@nixpkgs.nixlore.dev>
References: <228820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228820#issuecomment-1528806785
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > we could add other exceptions such as https://learn.microsoft.com/en-us/cpp/build/reference/ilk-name-incremental-database-file?view=msvc-170 / https://learn.microsoft.com/en-us/cpp/build/reference/linkrepro?view=msvc-170 if we wanted to have more fine-grained rejections.
> 
> Those ones are for outputs, so it shouldn't be able to write to bad paths anyway. If there are other input path flags, it would make sense to add them I think.

Though such flags exist: https://learn.microsoft.com/en-us/cpp/build/reference/manifestinput-specify-manifest-input?view=msvc-170 (list of flags: https://learn.microsoft.com/en-us/cpp/build/reference/linker-options?view=msvc-170)
