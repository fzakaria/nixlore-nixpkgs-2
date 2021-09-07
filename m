From: "Alexey-T" <Alexey-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_cudatext:_1.142.0_=E2=86=92_1.143.0?=
Date: Tue, 07 Sep 2021 12:10:52 +0000
Message-ID: <136912.c914250693@nixpkgs.nixlore.dev>
In-Reply-To: <136912@nixpkgs.nixlore.dev>
References: <136912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136912#issuecomment-914250693
X-GitHub-Login: Alexey-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get
> 
> ```
> [FORMS.PP] ExceptionOccurred 
>   Sender=EAccessViolation
>   Exception=Access violation
>   Stack trace:
>   $00000000006329A3
>   $00000000006117F9
>   $0000000000796CAD

You can help (a little) if you compile the Cud __with debug information On__ (IDE dialog "Project options"). Then on crash you will see more detailed  crash log.  Show it to us. @Mic92 

![ddd](https://user-images.githubusercontent.com/4154978/132342452-fdc196a0-c0d4-4a11-98cf-f1bfb425f4ac.png)
