From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reproxy: attempt to fix failing tests
Date: Wed, 19 May 2021 19:26:58 +0000
Message-ID: <123579.c844403280@nixpkgs.nixlore.dev>
In-Reply-To: <123579@nixpkgs.nixlore.dev>
References: <123579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123579#issuecomment-844403280
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still got a failur with 0.6
```
    file_test.go:99:
                Error Trace:    file_test.go:99
                Error:          Not equal:
                                expected: 1
                                actual  : 0
                Test:           TestFile_Events_BusyListener
--- FAIL: TestFile_Events_BusyListener (0.53s)
```
