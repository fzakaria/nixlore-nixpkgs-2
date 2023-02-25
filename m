From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.spacy_models.*: add Croatian, Korean, Finnish and Ukrainian language models
Date: Sat, 25 Feb 2023 23:49:38 +0000
Message-ID: <215176.c1445228976@nixpkgs.nixlore.dev>
In-Reply-To: <215176@nixpkgs.nixlore.dev>
References: <215176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215176#issuecomment-1445228976
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`test_verbs` needs to be updated:


```python
def test_verbs(doc_en_core_web_trf):
    assert [
        token.lemma_ for token in doc_en_core_web_trf if token.pos_ == "VERB"] == [
        'start',
        'work',
        'drive',
        'take',
        'tell',
        'shake',
        'turn',
        'talk',
        'say']
```

Also, consider updating `python310Packages.spacy-transformers` to 1.2.2.
