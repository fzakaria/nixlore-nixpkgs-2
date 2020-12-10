From: "JesusMtnez" <JesusMtnez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpie: 2.2.0 -> 2.3.0
Date: Thu, 10 Dec 2020 16:02:18 +0000
Message-ID: <102466.c742613819@nixpkgs.nixlore.dev>
In-Reply-To: <102466@nixpkgs.nixlore.dev>
References: <102466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102466#issuecomment-742613819
X-GitHub-Login: JesusMtnez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems dependencies are being provided successfully:
```
Processing ./httpie-2.3.0-py3-none-any.whl
Requirement already satisfied: Pygments>=2.5.2 in /nix/store/8fmm6n98ai12k3g9kbrv0bnxqxyja41j-python3.8-Pygments-2.7.2/lib/python3.8/site-packages (from httpie==2.3.0) (2.7.2)
Requirement already satisfied: requests-toolbelt>=0.9.1 in /nix/store/glfz5yfksfx7w692cnjxbmj9wyh1bms8-python3.8-requests-toolbelt-0.9.1/lib/python3.8/site-packages (from httpie==2.3.0) (0.9.1)
Requirement already satisfied: requests[socks]>=2.22.0 in /nix/store/978nzv1f9xw56dl0cjky34dbhjpgby3j-python3.8-requests-2.25.0/lib/python3.8/site-packages (from httpie==2.3.0) (2.25.0)
Requirement already satisfied: requests<3.0.0,>=2.0.1 in /nix/store/978nzv1f9xw56dl0cjky34dbhjpgby3j-python3.8-requests-2.25.0/lib/python3.8/site-packages (from requests-toolbelt>=0.9.1->httpie==2.3.0) (2.25.0)
Requirement already satisfied: certifi>=2017.4.17 in /nix/store/c6ppzc432a8q85ym8n9pxj9zd9jaw9qj-python3.8-certifi-2020.11.8/lib/python3.8/site-packages (from requests<3.0.0,>=2.0.1->requests-toolbelt>=0.9.1->httpie==2.3.0) (2020.11.8)
Requirement already satisfied: idna<3,>=2.5 in /nix/store/z28lxlcs4dir3gpwvl23qysfkqdl7935-python3.8-idna-2.10/lib/python3.8/site-packages (from requests<3.0.0,>=2.0.1->requests-toolbelt>=0.9.1->httpie==2.3.0) (2.10)
Requirement already satisfied: chardet<4,>=3.0.2 in /nix/store/l6752ijd11axzz235qwxwidfrc1h358k-python3.8-chardet-3.0.4/lib/python3.8/site-packages (from requests<3.0.0,>=2.0.1->requests-toolbelt>=0.9.1->httpie==2.3.0) (3.0.4)
Requirement already satisfied: urllib3<1.27,>=1.21.1 in /nix/store/lza0dk6xdqzdmjirwvgkq3jnrc8abs1l-python3.8-urllib3-1.26.2/lib/python3.8/site-packages (from requests<3.0.0,>=2.0.1->requests-toolbelt>=0.9.1->httpie==2.3.0) (1.26.2)
Requirement already satisfied: certifi>=2017.4.17 in /nix/store/c6ppzc432a8q85ym8n9pxj9zd9jaw9qj-python3.8-certifi-2020.11.8/lib/python3.8/site-packages (from requests<3.0.0,>=2.0.1->requests-toolbelt>=0.9.1->httpie==2.3.0) (2020.11.8)
Requirement already satisfied: idna<3,>=2.5 in /nix/store/z28lxlcs4dir3gpwvl23qysfkqdl7935-python3.8-idna-2.10/lib/python3.8/site-packages (from requests<3.0.0,>=2.0.1->requests-toolbelt>=0.9.1->httpie==2.3.0) (2.10)
Requirement already satisfied: chardet<4,>=3.0.2 in /nix/store/l6752ijd11axzz235qwxwidfrc1h358k-python3.8-chardet-3.0.4/lib/python3.8/site-packages (from requests<3.0.0,>=2.0.1->requests-toolbelt>=0.9.1->httpie==2.3.0) (3.0.4)
Requirement already satisfied: urllib3<1.27,>=1.21.1 in /nix/store/lza0dk6xdqzdmjirwvgkq3jnrc8abs1l-python3.8-urllib3-1.26.2/lib/python3.8/site-packages (from requests<3.0.0,>=2.0.1->requests-toolbelt>=0.9.1->httpie==2.3.0) (1.26.2)
Requirement already satisfied: PySocks!=1.5.7,>=1.5.6 in /nix/store/x8qdgplbfvm7slv3npry93bw0kl8mvgi-python3.8-pysocks-1.7.1/lib/python3.8/site-packages (from requests[socks]>=2.22.0->httpie==2.3.0) (1.7.1)
Installing collected packages: httpie
Successfully installed httpie-2.3.0
```
