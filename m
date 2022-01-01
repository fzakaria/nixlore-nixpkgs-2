From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromedriver: 91.0.4472.101 -> 92.0.4515.43 and aarch64-darwin support
Date: Sat, 01 Jan 2022 18:48:40 +0000
Message-ID: <128979.c1003599950@nixpkgs.nixlore.dev>
In-Reply-To: <128979@nixpkgs.nixlore.dev>
References: <128979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128979#issuecomment-1003599950
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

putting a grain of salt, not sure if it's a result of my setup but it seems it segfaults
this could be entirely my side. Would make sense if someone tests to confirm.

```
  remoteStacktrace: '0   chromedriver                        0x0000000104ed1408 __gxx_personality_v0 + 543364\n' +
    '1   chromedriver                        0x0000000104e67138 __gxx_personality_v0 + 108468\n' +
    '2   chromedriver                        0x0000000104a667d8 chromedriver + 157656\n' +
    '3   chromedriver                        0x0000000104a6137c chromedriver + 136060\n' +
    '4   chromedriver                        0x0000000104a543f4 chromedriver + 82932\n' +
    '5   chromedriver                        0x0000000104a5509c chromedriver + 86172\n' +
    '6   chromedriver                        0x0000000104a54650 chromedriver + 83536\n' +
    '7   chromedriver                        0x0000000104a53d04 chromedriver + 81156\n' +
    '8   chromedriver                        0x0000000104a52f1c chromedriver + 77596\n' +
    '9   chromedriver                        0x0000000104a531d0 chromedriver + 78288\n' +
    '10  chromedriver                        0x0000000104a68038 chromedriver + 163896\n' +
    '11  chromedriver                        0x0000000104abfe34 chromedriver + 523828\n' +
    '12  chromedriver                        0x0000000104abf7d4 chromedriver + 522196\n' +
    '13  chromedriver                        0x0000000104a8b238 chromedriver + 307768\n' +
    '14  chromedriver                        0x0000000104e94c7c __gxx_personality_v0 + 295672\n' +
    '15  chromedriver                        0x0000000104ea8bd8 __gxx_personality_v0 + 377428\n' +
    '16  chromedriver                        0x0000000104ead2b0 __gxx_personality_v0 + 395564\n' +
    '17  chromedriver                        0x0000000104ea99f8 __gxx_personality_v0 + 381044\n' +
    '18  chromedriver                        0x0000000104e8a754 __gxx_personality_v0 + 253392\n' +
    '19  chromedriver                        0x0000000104ec2a38 __gxx_personality_v0 + 483508\n' +
    '20  chromedriver                        0x0000000104ec2bac __gxx_personality_v0 + 483880\n' +
    '21  chromedriver                        0x0000000104ed7fec __gxx_personality_v0 + 570984\n' +
    '22  libsystem_pthread.dylib             0x00000001bc59d4ec _pthread_start + 148\n' +
    '23  libsystem_pthread.dylib             0x00000001bc5982d0 thread_start + 8\n'
    ```
