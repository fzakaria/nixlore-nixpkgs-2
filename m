From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libadwaita: Document why tests are disabled on darwin right now
Date: Tue, 25 Apr 2023 08:23:13 +0000
Message-ID: <228107.c1521379175@nixpkgs.nixlore.dev>
In-Reply-To: <228107@nixpkgs.nixlore.dev>
References: <228107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228107#issuecomment-1521379175
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The comment is no longer valid, but not all tests pass on my aarch64-darwin machine:

```
Summary of Failures:

 9/40 test-button-content           FAIL            0.40s   killed by signal 5 SIGTRAP

Ok:                 39  
Expected Fail:      0   
Fail:               1   
Unexpected Pass:    0   
Skipped:            0   
Timeout:            0
```

And I think there will be more tests failing on a headless setup.
