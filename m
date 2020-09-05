From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatext: init at 1.111.0
Date: Sat, 05 Sep 2020 16:36:05 +0000
Message-ID: <97063.c687633421@nixpkgs.nixlore.dev>
In-Reply-To: <97063@nixpkgs.nixlore.dev>
References: <97063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97063#issuecomment-687633421
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still don't work.

It is definitely build from a15ce2e and i have done a `nix-collect-garbage -d` to actually build it again.

```
[davidak@nixos:~]$ tree .config/cudatext/data/lexlib
.config/cudatext/data/lexlib
├── Assembly.cuda-lexmap
├── Assembly.lcf
├── Bash script.cuda-lexmap
├── Bash script.lcf
├── Batch files.cuda-lexmap
├── Batch files.lcf
├── C++.cuda-lexmap
├── C.cuda-lexmap
├── C++.lcf
├── C.lcf
├── CSS.cuda-lexmap
├── CSS.lcf
├── HTML.cuda-lexmap
├── HTML.lcf
├── Ini files.cuda-lexmap
├── Ini files.lcf
├── JavaScript.cuda-lexmap
├── JavaScript.lcf
├── JSDoc.cuda-lexmap
├── JSDoc.lcf
├── JSON.cuda-lexmap
├── JSON.lcf
├── Lua.cuda-lexmap
├── Lua.lcf
├── Markdown.cuda-lexmap
├── Markdown.lcf
├── PHP.cuda-lexmap
├── PHP_.cuda-lexmap
├── PHP.lcf
├── PHP_.lcf
├── Python.cuda-lexmap
├── Python.lcf
├── RegEx.cuda-lexmap
├── RegEx.lcf
├── reStructuredText.cuda-lexmap
├── reStructuredText.lcf
├── Search results.cuda-lexmap
├── Search results.lcf
├── VBScript.cuda-lexmap
├── VBScript.lcf
├── XML.cuda-lexmap
├── XML.lcf
├── YAML.cuda-lexmap
└── YAML.lcf

0 directories, 44 files
```
