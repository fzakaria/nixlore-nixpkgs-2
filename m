From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reproxy: attempt to fix failing tests
Date: Thu, 20 May 2021 05:59:02 +0000
Message-ID: <123579.c844724907@nixpkgs.nixlore.dev>
In-Reply-To: <123579@nixpkgs.nixlore.dev>
References: <123579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123579#issuecomment-844724907
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still got a failur with 0.6
> 
> ```
>     file_test.go:99:
>                 Error Trace:    file_test.go:99
>                 Error:          Not equal:
>                                 expected: 1
>                                 actual  : 0
>                 Test:           TestFile_Events_BusyListener
> --- FAIL: TestFile_Events_BusyListener (0.53s)
> ```

Hm, that strange, it works for me on nixos x86_64 and macos x86_64.
