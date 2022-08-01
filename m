From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs-cluster: 1.0.1 -> 1.0.2
Date: Mon, 01 Aug 2022 16:51:56 +0000
Message-ID: <181382.c1201460738@nixpkgs.nixlore.dev>
In-Reply-To: <181382@nixpkgs.nixlore.dev>
References: <181382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181382#issuecomment-1201460738
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During the tests, the macOS firewall asks three times if I wish to allow incoming connections. If I click the button to allow it or I just ignore the dialog box and do nothing, then the tests pass but if I click the button to deny incoming connections, the test fails with the same error message as OfBorg.
![screenshot 1](https://user-images.githubusercontent.com/15217907/182189076-41a16885-ae8d-4648-8faf-313d75a1af99.png)
![screenshot 2](https://user-images.githubusercontent.com/15217907/182189072-bf2e03b2-aebf-4564-8314-f9def49ca2df.png)
![screenshot 3](https://user-images.githubusercontent.com/15217907/182189066-b3f8e4a9-10c5-4b9d-9e30-b6a402842f9a.png)
Here is my translation of the text in the dialog box:

> Do you want the program "common.test" to accept incoming network connections?
> Clicking on "Do not allow" may limit the behaviour of the program. This setting can be changed in the system preferences "Security" under "Firewall".

If I deactivate the macOS firewall, the tests also pass.
There is also an option to block all incoming connections, which also causes the test to pass for some reason.

So in summary, I suspect that this may have something to do with the macOS firewall but I'm not sure what the difference between my machine and OfBorg is.
