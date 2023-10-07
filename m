From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-interpreter: 0.1.4 -> 0.1.7
Date: Sat, 07 Oct 2023 01:14:19 +0000
Message-ID: <259493.c1751542352@nixpkgs.nixlore.dev>
In-Reply-To: <259493@nixpkgs.nixlore.dev>
References: <259493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259493#issuecomment-1751542352
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 259493` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- open-interpreter
- open-interpreter.dist
```bash
❯ ./results/open-interpreter/bin/interpreter -h
usage: interpreter [-h] [-s SYSTEM_MESSAGE] [-l] [-y] [-d] [-m MODEL] [-t TEMPERATURE] [-c CONTEXT_WINDOW] [-x MAX_TOKENS] [-b MAX_BUDGET] [-ab API_BASE] [-ak API_KEY]
                   [-safe {off,ask,auto}] [--config] [--conversations] [-f] [--version]

Open Interpreter

options:
  -h, --help            show this help message and exit
  -s SYSTEM_MESSAGE, --system_message SYSTEM_MESSAGE
                        prompt / custom instructions for the language model
  -l, --local           run in local mode
  -y, --auto_run        automatically run the interpreter
  -d, --debug_mode      run in debug mode
  -m MODEL, --model MODEL
                        model to use for the language model
  -t TEMPERATURE, --temperature TEMPERATURE
                        optional temperature setting for the language model
  -c CONTEXT_WINDOW, --context_window CONTEXT_WINDOW
                        optional context window size for the language model
  -x MAX_TOKENS, --max_tokens MAX_TOKENS
                        optional maximum number of tokens for the language model
  -b MAX_BUDGET, --max_budget MAX_BUDGET
                        optionally set the max budget (in USD) for your llm calls
  -ab API_BASE, --api_base API_BASE
                        optionally set the API base URL for your llm calls (this will override environment variables)
  -ak API_KEY, --api_key API_KEY
                        optionally set the API key for your llm calls (this will override environment variables)
  -safe {off,ask,auto}, --safe_mode {off,ask,auto}
                        optionally enable safety mechanisms like code scanning; valid options are off, ask, and auto
  --config              open config.yaml file in text editor
  --conversations       list conversations to resume
  -f, --fast            (depracated) runs `interpreter --model gpt-3.5-turbo`
  --version             get Open Interpreter's version number
```
