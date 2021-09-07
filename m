From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_cudatext:_1.142.0_=E2=86=92_1.143.0?=
Date: Tue, 07 Sep 2021 02:07:23 +0000
Message-ID: <136912.c913937888@nixpkgs.nixlore.dev>
In-Reply-To: <136912@nixpkgs.nixlore.dev>
References: <136912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136912#issuecomment-913937888
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get

```
[FORMS.PP] ExceptionOccurred 
  Sender=EAccessViolation
  Exception=Access violation
  Stack trace:
  $00000000006329A3
  $00000000006117F9
  $0000000000796CAD
  $000000000079668D
  $00000000007927C3
  $000000000069F7B1
  $000000000069F6CB
  $000000000047B6AA
  $000000000044B870
  $000000000043A21C
[FORMS.PP] ExceptionOccurred 
```

when running `cudatext` but this might be because of sway, also I have xwayland.
