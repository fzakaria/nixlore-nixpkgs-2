From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.testfixtures: 6.18.0 -> 6.18.1
Date: Sun, 22 Aug 2021 00:45:42 +0000
Message-ID: <135102.c903194701@nixpkgs.nixlore.dev>
In-Reply-To: <135102@nixpkgs.nixlore.dev>
References: <135102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135102#issuecomment-903194701
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`homeassistant` tests fail with:

```
>       update_polling_method.assert_called_once()
E       AssertionError: Expected 'get_state' to have been called once. Called 2 times.
E       Calls: [call(False), call(True)].
E       
E       pytest introspection follows:
E       
E       Args:
E       assert (True,) == ()
E         Left contains one more item: True
E         Use -v to get the full diff
```

in `test_async_update_locked_callback_and_update[pyloop]`
