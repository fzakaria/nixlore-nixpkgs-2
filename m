From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmime3: 3.2.12 -> 3.2.14
Date: Fri, 19 Aug 2022 12:05:23 +0000
Message-ID: <187365.c1220596066@nixpkgs.nixlore.dev>
In-Reply-To: <187365@nixpkgs.nixlore.dev>
References: <187365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187365#issuecomment-1220596066
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like notmuch tests fail:
```
T220-reply: Testing "notmuch reply" in several variations
 FAIL   Reply to a message with multiple Cc headers
        --- T220-reply.17.expected      2022-08-19 11:57:12.375403627 +0000
        +++ T220-reply.17.output        2022-08-19 11:57:12.375403627 +0000
        @@ -1,7 +1,7 @@
         From: Notmuch Test Suite <test_suite@notmuchmail.org>
         Subject: Re: wowsers!
         To: Alice <alice@example.org>, Daniel <daniel@example.org>
        -Cc: Bob <bob@example.org>, Charles <charles@example.org>
        +Cc: Charles <charles@example.org>
         In-Reply-To: <multiple-cc@example.org>
         References: <multiple-cc@example.org>
```
cc @flokli @puckipedia
